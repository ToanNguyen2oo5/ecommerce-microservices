-- =============================================================================
-- Seed Sample Data for All Ecommerce Microservices (PostgreSQL)
-- Run via: Get-Content -Raw -Encoding UTF8 docker/postgres/seed-sample-data.sql | docker exec -i ecommerce-postgres psql -U admin -v ON_ERROR_STOP=1
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. AUTHSERVICE (roles, users, user_role)
-- -----------------------------------------------------------------------------
\connect authservice

INSERT INTO roles (id, role_name) VALUES
  (1, 'USER'),
  (2, 'PM'),
  (3, 'ADMIN')
ON CONFLICT (id) DO NOTHING;

INSERT INTO users (user_id, full_name, user_name, email, gender, phone_number, image_url, keycloak_user_id) VALUES
  (1, 'Admin EzBuy',    'adminuser', 'adminuser@local.dev', 'MALE',   '0901234567', 'https://api.dicebear.com/9.x/avataaars/svg?seed=adminuser', '84e38464-e71f-47f9-bd34-48d789ee6b5f'),
  (2, 'Nguyễn Văn An',  'testuser',  'testuser@local.dev',  'MALE',   '0912345678', 'https://api.dicebear.com/9.x/avataaars/svg?seed=testuser',  '51272676-3569-4c0f-bcea-89b3ea7d6023'),
  (3, 'Trần Minh Thư',  'minhthu',   'minhthu@local.dev',   'FEMALE', '0987654321', 'https://api.dicebear.com/9.x/avataaars/svg?seed=minhthu',   NULL),
  (4, 'Lê Hoàng Nam',   'hoangnam',  'hoangnam@local.dev',  'MALE',   '0933445566', 'https://api.dicebear.com/9.x/avataaars/svg?seed=hoangnam',  NULL)
ON CONFLICT (user_id) DO UPDATE SET
  full_name = EXCLUDED.full_name,
  keycloak_user_id = COALESCE(EXCLUDED.keycloak_user_id, users.keycloak_user_id);

INSERT INTO user_role (user_id, role_id) VALUES
  (1, 3), (1, 1),
  (2, 1),
  (3, 1),
  (4, 2), (4, 1)
ON CONFLICT DO NOTHING;

SELECT setval(pg_get_serial_sequence('roles', 'id'), COALESCE((SELECT MAX(id) FROM roles), 1), true);
SELECT setval(pg_get_serial_sequence('users', 'user_id'), COALESCE((SELECT MAX(user_id) FROM users), 1), true);

-- -----------------------------------------------------------------------------
-- 2. PRODUCTSERVICE (categories, products)
-- -----------------------------------------------------------------------------
\connect productservice

INSERT INTO categories (category_id, category_title, image_url, parent_category_id, created_at, updated_at) VALUES
  (1, 'Điện thoại & Phụ kiện', 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=600&q=80', NULL, NOW(), NOW()),
  (2, 'Laptop & Máy tính',     'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=600&q=80', NULL, NOW(), NOW()),
  (3, 'Âm thanh & Tai nghe',   'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&q=80', NULL, NOW(), NOW()),
  (4, 'Đồng hồ thông minh',    'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80', NULL, NOW(), NOW()),
  (5, 'Thiết bị gia dụng',     'https://images.unsplash.com/photo-1558317374-067fb5f30001?w=600&q=80', NULL, NOW(), NOW()),
  (6, 'Phụ kiện Gaming',       'https://images.unsplash.com/photo-1542751371-adc38448a05e?w=600&q=80', NULL, NOW(), NOW())
ON CONFLICT (category_id) DO UPDATE SET
  category_title = EXCLUDED.category_title,
  image_url = EXCLUDED.image_url,
  updated_at = NOW();

INSERT INTO products (product_id, product_title, image_url, sku, price_unit, quantity, category_id, created_at, updated_at) VALUES
  (1,  'iPhone 16 Pro Max 256GB Titan Tự Nhiên',      'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&q=80', 'SKU-IP16PM-256', 32990000, 45, 1, NOW(), NOW()),
  (2,  'Samsung Galaxy S24 Ultra 5G 512GB',           'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?w=600&q=80', 'SKU-S24U-512',   29990000, 38, 1, NOW(), NOW()),
  (3,  'MacBook Air M3 13 inch 16GB/512GB',           'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&q=80', 'SKU-MBA-M3-13',  31490000, 25, 2, NOW(), NOW()),
  (4,  'Laptop Gaming ASUS ROG Zephyrus G16 OLED',    'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=600&q=80', 'SKU-ROG-G16',    48990000, 12, 2, NOW(), NOW()),
  (5,  'Tai nghe chống ồn Sony WH-1000XM5 Wireless',  'https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?w=600&q=80', 'SKU-SONY-XM5',    6990000, 60, 3, NOW(), NOW()),
  (6,  'Tai nghe Apple AirPods Pro 2 USB-C',          'https://images.unsplash.com/photo-1600294037681-c80b4cb5b434?w=600&q=80', 'SKU-APP2-USBC',   5690000, 85, 3, NOW(), NOW()),
  (7,  'Apple Watch Series 10 GPS 42mm Viền Nhôm',    'https://images.unsplash.com/photo-1434493789847-2f02dc6ca35d?w=600&q=80', 'SKU-AWS10-42',   10990000, 40, 4, NOW(), NOW()),
  (8,  'Đồng hồ thể thao Garmin Forerunner 265',      'https://images.unsplash.com/photo-1508685096489-7aacd43bd3b1?w=600&q=80', 'SKU-GARMIN-265', 11490000, 22, 4, NOW(), NOW()),
  (9,  'Robot hút bụi lau nhà Roborock Q Revo Pro',   'https://images.unsplash.com/photo-1558317374-067fb5f30001?w=600&q=80', 'SKU-ROBO-QREVO', 16990000, 18, 5, NOW(), NOW()),
  (10, 'Máy lọc không khí Dyson Purifier Cool TP07',  'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=600&q=80', 'SKU-DYSON-TP07', 13490000, 15, 5, NOW(), NOW()),
  (11, 'Bàn phím cơ Keychron Q1 Pro QMK/VIA Wireless','https://images.unsplash.com/photo-1595225476474-87563907a212?w=600&q=80', 'SKU-KEY-Q1PRO',   4690000, 30, 6, NOW(), NOW()),
  (12, 'Chuột Logitech G Pro X Superlight 2 Wireless','https://images.unsplash.com/photo-1527814050087-3793815479db?w=600&q=80', 'SKU-LOGI-GPX2',   3590000, 50, 6, NOW(), NOW())
ON CONFLICT (product_id) DO UPDATE SET
  product_title = EXCLUDED.product_title,
  image_url = EXCLUDED.image_url,
  price_unit = EXCLUDED.price_unit,
  quantity = EXCLUDED.quantity,
  category_id = EXCLUDED.category_id,
  updated_at = NOW();

SELECT setval(pg_get_serial_sequence('categories', 'category_id'), COALESCE((SELECT MAX(category_id) FROM categories), 1), true);
SELECT setval(pg_get_serial_sequence('products', 'product_id'), COALESCE((SELECT MAX(product_id) FROM products), 1), true);

-- -----------------------------------------------------------------------------
-- 3. INVENTORYSERVICE (inventory)
-- -----------------------------------------------------------------------------
\connect inventoryservice

TRUNCATE TABLE inventory RESTART IDENTITY;
INSERT INTO inventory (id, product_name, quantity) VALUES
  (1,  'SKU-IP16PM-256', 45),
  (2,  'SKU-S24U-512',   38),
  (3,  'SKU-MBA-M3-13',  25),
  (4,  'SKU-ROG-G16',    12),
  (5,  'SKU-SONY-XM5',   60),
  (6,  'SKU-APP2-USBC',  85),
  (7,  'SKU-AWS10-42',   40),
  (8,  'SKU-GARMIN-265', 22),
  (9,  'SKU-ROBO-QREVO', 18),
  (10, 'SKU-DYSON-TP07', 15),
  (11, 'SKU-KEY-Q1PRO',  30),
  (12, 'SKU-LOGI-GPX2',  50);

SELECT setval(pg_get_serial_sequence('inventory', 'id'), COALESCE((SELECT MAX(id) FROM inventory), 1), true);

-- -----------------------------------------------------------------------------
-- 4. ORDERSERVICE (carts, orders)
-- -----------------------------------------------------------------------------
\connect orderservice

INSERT INTO carts (cart_id, user_id, created_at, updated_at) VALUES
  (1, 2, NOW() - INTERVAL '5 days', NOW()),
  (2, 3, NOW() - INTERVAL '3 days', NOW()),
  (3, 1, NOW() - INTERVAL '1 day',  NOW())
ON CONFLICT (cart_id) DO NOTHING;

INSERT INTO orders (order_id, order_date, order_desc, order_fee, product_id, cart_id, created_at, updated_at) VALUES
  (1, NOW() - INTERVAL '4 days', 'Giao giờ hành chính tại Quận 1, TP.HCM', 32990000, 1,  1, NOW() - INTERVAL '4 days', NOW()),
  (2, NOW() - INTERVAL '3 days', 'Đơn hàng MacBook Air M3 chính hãng',     31490000, 3,  1, NOW() - INTERVAL '3 days', NOW()),
  (3, NOW() - INTERVAL '2 days', 'Giao nhanh nội thành Hà Nội',             6990000, 5,  2, NOW() - INTERVAL '2 days', NOW()),
  (4, NOW() - INTERVAL '1 day',  'Gói quà sinh nhật giúp mình',             5690000, 6,  2, NOW() - INTERVAL '1 day',  NOW()),
  (5, NOW() - INTERVAL '3 hours','Đơn phụ kiện gaming Logitech',            3590000, 12, 3, NOW() - INTERVAL '3 hours',NOW())
ON CONFLICT (order_id) DO UPDATE SET
  order_desc = EXCLUDED.order_desc,
  order_fee = EXCLUDED.order_fee;

SELECT setval(pg_get_serial_sequence('carts', 'cart_id'), COALESCE((SELECT MAX(cart_id) FROM carts), 1), true);
SELECT setval(pg_get_serial_sequence('orders', 'order_id'), COALESCE((SELECT MAX(order_id) FROM orders), 1), true);

-- -----------------------------------------------------------------------------
-- 5. PAYMENTSERVICE (payments)
-- -----------------------------------------------------------------------------
\connect paymentservice

CREATE TABLE IF NOT EXISTS payments (
  payment_id INTEGER GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
  order_id INTEGER,
  user_id BIGINT,
  is_payed BOOLEAN,
  payment_status VARCHAR(255)
);

INSERT INTO payments (payment_id, order_id, user_id, is_payed, payment_status) VALUES
  (1, 1, 2, true,  'COMPLETED'),
  (2, 2, 2, true,  'COMPLETED'),
  (3, 3, 3, true,  'COMPLETED'),
  (4, 4, 3, false, 'IN_PROGRESS'),
  (5, 5, 1, false, 'NOT_STARTED')
ON CONFLICT (payment_id) DO UPDATE SET
  is_payed = EXCLUDED.is_payed,
  payment_status = EXCLUDED.payment_status;

SELECT setval(pg_get_serial_sequence('payments', 'payment_id'), COALESCE((SELECT MAX(payment_id) FROM payments), 1), true);

-- -----------------------------------------------------------------------------
-- 6. SHIPPINGSERVICE (order_items)
-- -----------------------------------------------------------------------------
\connect shippingservice

CREATE TABLE IF NOT EXISTS order_items (
  order_id INTEGER NOT NULL,
  product_id INTEGER NOT NULL,
  created_at TIMESTAMPTZ,
  updated_at TIMESTAMPTZ,
  ordered_quantity INTEGER,
  PRIMARY KEY (order_id, product_id)
);

INSERT INTO order_items (order_id, product_id, ordered_quantity, created_at, updated_at) VALUES
  (1, 1,  1, NOW() - INTERVAL '4 days', NOW()),
  (1, 6,  1, NOW() - INTERVAL '4 days', NOW()),
  (2, 3,  1, NOW() - INTERVAL '3 days', NOW()),
  (3, 5,  1, NOW() - INTERVAL '2 days', NOW()),
  (4, 6,  2, NOW() - INTERVAL '1 day',  NOW()),
  (5, 12, 1, NOW() - INTERVAL '3 hours',NOW())
ON CONFLICT (order_id, product_id) DO UPDATE SET
  ordered_quantity = EXCLUDED.ordered_quantity,
  updated_at = NOW();

-- -----------------------------------------------------------------------------
-- 7. FAVOURITESERVICE (favourites)
-- -----------------------------------------------------------------------------
\connect favouriteservice

TRUNCATE TABLE favourites;
INSERT INTO favourites (user_id, product_id, like_date) VALUES
  (2, 1,  TIMESTAMP '2026-11-20 09:00:00'),
  (2, 3,  TIMESTAMP '2026-11-21 14:30:00'),
  (2, 5,  TIMESTAMP '2026-11-22 20:15:00'),
  (3, 2,  TIMESTAMP '2026-11-23 10:00:00'),
  (3, 7,  TIMESTAMP '2026-11-24 16:45:00'),
  (1, 4,  TIMESTAMP '2026-11-24 21:00:00');

-- -----------------------------------------------------------------------------
-- 8. RATINGSERVICE (rating)
-- -----------------------------------------------------------------------------
\connect ratingservice

INSERT INTO rating (id, product_id, product_name, rating_star, content, first_name, last_name, created_by, created_on, last_modified_by, last_modified_on) VALUES
  (1, 1,  'iPhone 16 Pro Max 256GB Titan Tự Nhiên',     5, 'Máy cực mượt, camera zoom 5x nét căng, pin dùng thoải mái gần 2 ngày!', 'An',   'Nguyễn', 'testuser',  NOW() - INTERVAL '3 days', 'testuser',  NOW() - INTERVAL '3 days'),
  (2, 1,  'iPhone 16 Pro Max 256GB Titan Tự Nhiên',     5, 'Màu Titan tự nhiên bên ngoài sang hơn trong ảnh, đóng gói rất kỹ.',     'Thư',  'Trần',   'minhthu',   NOW() - INTERVAL '2 days', 'minhthu',   NOW() - INTERVAL '2 days'),
  (3, 2,  'Samsung Galaxy S24 Ultra 5G 512GB',          5, 'Màn hình chống chói xuất sắc, bút S-Pen ghi chú họp hành siêu tiện.',   'Nam',  'Lê',     'hoangnam',  NOW() - INTERVAL '2 days', 'hoangnam',  NOW() - INTERVAL '2 days'),
  (4, 3,  'MacBook Air M3 13 inch 16GB/512GB',          5, 'Nhẹ, pin trâu 14 tiếng, bản 16GB RAM chạy Docker và IDE rất êm.',       'An',   'Nguyễn', 'testuser',  NOW() - INTERVAL '1 day',  'testuser',  NOW() - INTERVAL '1 day'),
  (5, 5,  'Tai nghe chống ồn Sony WH-1000XM5 Wireless', 4, 'Chống ồn đỉnh cao khi ngồi quán cà phê, đeo lâu hơi ấm tai một chút.',  'Thư',  'Trần',   'minhthu',   NOW() - INTERVAL '1 day',  'minhthu',   NOW() - INTERVAL '1 day'),
  (6, 6,  'Tai nghe Apple AirPods Pro 2 USB-C',         5, 'Transparency mode tự nhiên như không đeo, chuyển thiết bị Apple cực nhạy.','An','Nguyễn', 'testuser',  NOW() - INTERVAL '12 hours','testuser', NOW() - INTERVAL '12 hours'),
  (7, 7,  'Apple Watch Series 10 GPS 42mm Viền Nhôm',   5, 'Mỏng nhẹ hơn đời cũ rõ rệt, màn hình góc nghiêng rất sáng.',            'Thư',  'Trần',   'minhthu',   NOW() - INTERVAL '6 hours','minhthu',   NOW() - INTERVAL '6 hours'),
  (8, 12, 'Chuột Logitech G Pro X Superlight 2 Wireless',5,'Siêu nhẹ 60g, cảm biến HERO 2 bắn FPS cực chuẩn.',                     'Nam',  'Lê',     'hoangnam',  NOW() - INTERVAL '2 hours','hoangnam',  NOW() - INTERVAL '2 hours')
ON CONFLICT (id) DO UPDATE SET
  content = EXCLUDED.content,
  rating_star = EXCLUDED.rating_star;

SELECT setval(pg_get_serial_sequence('rating', 'id'), COALESCE((SELECT MAX(id) FROM rating), 1), true);

-- -----------------------------------------------------------------------------
-- 9. MEDIASERVICE (media)
-- -----------------------------------------------------------------------------
\connect mediaservice

INSERT INTO media (id, caption, file_name, file_path, media_type) VALUES
  (1, 'iPhone 16 Pro Max Banner',   'iphone-16-pro-max.jpg', 'samples/iphone-16-pro-max.jpg', 'image/jpeg'),
  (2, 'Samsung S24 Ultra Banner',   'galaxy-s24-ultra.jpg',  'samples/galaxy-s24-ultra.jpg',  'image/jpeg'),
  (3, 'MacBook Air M3 Thumbnail',   'macbook-air-m3.jpg',    'samples/macbook-air-m3.jpg',    'image/jpeg'),
  (4, 'ASUS ROG G16 Thumbnail',     'rog-zephyrus-g16.jpg',  'samples/rog-zephyrus-g16.jpg',  'image/jpeg'),
  (5, 'Sony WH-1000XM5 Thumbnail',  'sony-wh1000xm5.jpg',    'samples/sony-wh1000xm5.jpg',    'image/jpeg'),
  (6, 'AirPods Pro 2 Thumbnail',    'airpods-pro-2.jpg',     'samples/airpods-pro-2.jpg',     'image/jpeg')
ON CONFLICT (id) DO UPDATE SET
  caption = EXCLUDED.caption,
  file_name = EXCLUDED.file_name;

SELECT setval(pg_get_serial_sequence('media', 'id'), COALESCE((SELECT MAX(id) FROM media), 1), true);

-- -----------------------------------------------------------------------------
-- 10. TAXSERVICE (tax_class, tax_rate)
-- -----------------------------------------------------------------------------
\connect taxservice

INSERT INTO tax_class (id, name, created_by, created_on, last_modified_by, last_modified_on) VALUES
  (1, 'VAT Tiêu chuẩn (10%)',       'adminuser', NOW(), 'adminuser', NOW()),
  (2, 'VAT Ưu đãi Công nghệ (8%)',  'adminuser', NOW(), 'adminuser', NOW()),
  (3, 'Hàng Miễn thuế (0%)',        'adminuser', NOW(), 'adminuser', NOW())
ON CONFLICT (id) DO UPDATE SET name = EXCLUDED.name;

INSERT INTO tax_rate (id, rate, zip_code, tax_class_id, state_or_province_id, country_id, created_by, created_on, last_modified_by, last_modified_on) VALUES
  (1, 10.0, '700000', 1, 79, 84, 'adminuser', NOW(), 'adminuser', NOW()),
  (2,  8.0, '100000', 2,  1, 84, 'adminuser', NOW(), 'adminuser', NOW()),
  (3,  8.0, '550000', 2, 48, 84, 'adminuser', NOW(), 'adminuser', NOW()),
  (4,  0.0, '900000', 3, 92, 84, 'adminuser', NOW(), 'adminuser', NOW())
ON CONFLICT (id) DO UPDATE SET rate = EXCLUDED.rate, zip_code = EXCLUDED.zip_code;

SELECT setval(pg_get_serial_sequence('tax_class', 'id'), COALESCE((SELECT MAX(id) FROM tax_class), 1), true);
SELECT setval(pg_get_serial_sequence('tax_rate', 'id'), COALESCE((SELECT MAX(id) FROM tax_rate), 1), true);

-- -----------------------------------------------------------------------------
-- 11. PROMOTIONSERVICE (promotion, promotion_apply, promotion_usage)
-- -----------------------------------------------------------------------------
\connect promotionservice

INSERT INTO promotion (id, name, slug, description, coupon_code, discount_type, usage_type, apply_to, usage_limit, usage_count, discount_percentage, discount_amount, minimum_order_purchase_amount, is_active, start_date, end_date, created_by, created_on, last_modified_by, last_modified_on) VALUES
  (1, 'Siêu Sale Cuối Năm Giảm 10%', 'sieu-sale-cuoi-nam-10', 'Giảm 10% cho các dòng Điện thoại & Laptop', 'EZBUY10',   'PERCENTAGE', 'LIMITED',   'CATEGORY', 500, 2, 10, 0,      5000000,  true, NOW() - INTERVAL '7 days', NOW() + INTERVAL '60 days', 'adminuser', NOW(), 'adminuser', NOW()),
  (2, 'Voucher Giảm Trực Tiếp 500K', 'voucher-giam-500k',     'Giảm ngay 500.000đ cho đơn từ 10 triệu',     'GIAM500K',  'FIXED',      'LIMITED',   'PRODUCT',  200, 1, 0,  500000, 10000000, true, NOW() - INTERVAL '3 days', NOW() + INTERVAL '30 days', 'adminuser', NOW(), 'adminuser', NOW()),
  (3, 'Ưu Đãi Phụ Kiện Âm Thanh 15%','uu-dai-am-thanh-15',    'Giảm 15% cho tai nghe Sony & Apple',         'AUDIO15',   'PERCENTAGE', 'UNLIMITED', 'CATEGORY', 0,   0, 15, 0,      2000000,  true, NOW() - INTERVAL '1 day',  NOW() + INTERVAL '45 days', 'adminuser', NOW(), 'adminuser', NOW())
ON CONFLICT (id) DO UPDATE SET
  name = EXCLUDED.name,
  is_active = EXCLUDED.is_active,
  end_date = EXCLUDED.end_date;

TRUNCATE TABLE promotion_apply, promotion_usage RESTART IDENTITY;
INSERT INTO promotion_apply (id, promotion_id, brand_id, category_id, product_id, created_by, created_on, last_modified_by, last_modified_on) VALUES
  (1, 1, NULL, 1, NULL, 'adminuser', NOW(), 'adminuser', NOW()),
  (2, 1, NULL, 2, NULL, 'adminuser', NOW(), 'adminuser', NOW()),
  (3, 2, NULL, NULL, 1, 'adminuser', NOW(), 'adminuser', NOW()),
  (4, 2, NULL, NULL, 3, 'adminuser', NOW(), 'adminuser', NOW()),
  (5, 3, NULL, 3, NULL, 'adminuser', NOW(), 'adminuser', NOW());

INSERT INTO promotion_usage (id, promotion_id, user_id, order_id, product_id, created_by, created_on, last_modified_by, last_modified_on) VALUES
  (1, 1, '2', 1, 1, 'testuser', NOW() - INTERVAL '4 days', 'testuser', NOW() - INTERVAL '4 days'),
  (2, 2, '2', 2, 3, 'testuser', NOW() - INTERVAL '3 days', 'testuser', NOW() - INTERVAL '3 days'),
  (3, 1, '3', 3, 5, 'minhthu',  NOW() - INTERVAL '2 days', 'minhthu',  NOW() - INTERVAL '2 days');

SELECT setval(pg_get_serial_sequence('promotion', 'id'), COALESCE((SELECT MAX(id) FROM promotion), 1), true);
SELECT setval(pg_get_serial_sequence('promotion_apply', 'id'), COALESCE((SELECT MAX(id) FROM promotion_apply), 1), true);
SELECT setval(pg_get_serial_sequence('promotion_usage', 'id'), COALESCE((SELECT MAX(id) FROM promotion_usage), 1), true);

-- -----------------------------------------------------------------------------
-- 12. NOTIFICATIONSERVICE (ecommerce DB: notifications, payments)
-- -----------------------------------------------------------------------------
\connect ecommerce

CREATE TABLE IF NOT EXISTS notifications (
  id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
  content VARCHAR(255),
  recipient_id VARCHAR(255),
  read BOOLEAN NOT NULL DEFAULT false,
  timestamp TIMESTAMP WITHOUT TIME ZONE,
  notification_type VARCHAR(255),
  link VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS payments (
  id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
  payment_id INTEGER,
  is_payed BOOLEAN,
  payment_status VARCHAR(255),
  order_id INTEGER,
  user_id BIGINT
);

TRUNCATE TABLE notifications, payments RESTART IDENTITY;
INSERT INTO notifications (id, content, recipient_id, read, timestamp, notification_type, link) VALUES
  (1, 'Đơn hàng #1 (iPhone 16 Pro Max) đã thanh toán thành công!', '2', true,  NOW() - INTERVAL '4 days', 'ORDER_PAID',    '/orders'),
  (2, 'Đơn hàng #2 (MacBook Air M3) đã được bàn giao cho đơn vị vận chuyển.', '2', false, NOW() - INTERVAL '2 days', 'ORDER_SHIPPED', '/orders'),
  (3, 'Voucher GIAM500K sắp hết hạn — dùng ngay cho đơn từ 10 triệu!', '2', false, NOW() - INTERVAL '5 hours','PROMOTION',     '/products'),
  (4, 'Đơn hàng #3 (Sony WH-1000XM5) đã thanh toán thành công!', '3', true,  NOW() - INTERVAL '2 days', 'ORDER_PAID',    '/orders'),
  (5, 'Đơn hàng mới #5 cần xác nhận từ quản trị viên.', '1', false, NOW() - INTERVAL '1 hour', 'ADMIN_ALERT',   '/admin/orders');

INSERT INTO payments (id, payment_id, is_payed, payment_status, order_id, user_id) VALUES
  (1, 1, true, 'COMPLETED', 1, 2),
  (2, 2, true, 'COMPLETED', 2, 2),
  (3, 3, true, 'COMPLETED', 3, 3);

SELECT setval(pg_get_serial_sequence('notifications', 'id'), COALESCE((SELECT MAX(id) FROM notifications), 1), true);
SELECT setval(pg_get_serial_sequence('payments', 'id'), COALESCE((SELECT MAX(id) FROM payments), 1), true);
