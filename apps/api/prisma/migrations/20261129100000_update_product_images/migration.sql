-- Đổi ảnh sản phẩm từ ảnh ngẫu nhiên (picsum.photos) sang hình minh họa đúng tên đồ uống,
-- lưu trong apps/web/public/products. So khớp theo URL cũ (ASCII) để không phụ thuộc dấu tiếng Việt.

UPDATE "Product" SET "imageUrl" = '/products/ca-phe-sua.png' WHERE "imageUrl" = 'https://picsum.photos/seed/ca-phe-sua/400/300';
UPDATE "Product" SET "imageUrl" = '/products/americano.png' WHERE "imageUrl" = 'https://picsum.photos/seed/americano/400/300';
UPDATE "Product" SET "imageUrl" = '/products/cappuccino.png' WHERE "imageUrl" = 'https://picsum.photos/seed/cappuccino/400/300';
UPDATE "Product" SET "imageUrl" = '/products/latte.png' WHERE "imageUrl" = 'https://picsum.photos/seed/latte/400/300';
UPDATE "Product" SET "imageUrl" = '/products/bac-xiu.png' WHERE "imageUrl" = 'https://picsum.photos/seed/bac-xiu/400/300';
UPDATE "Product" SET "imageUrl" = '/products/tra-dao.png' WHERE "imageUrl" = 'https://picsum.photos/seed/tra-dao/400/300';
UPDATE "Product" SET "imageUrl" = '/products/tra-vai.png' WHERE "imageUrl" = 'https://picsum.photos/seed/tra-vai/400/300';
UPDATE "Product" SET "imageUrl" = '/products/matcha.png' WHERE "imageUrl" = 'https://picsum.photos/seed/matcha/400/300';
UPDATE "Product" SET "imageUrl" = '/products/ca-phe-kem-trung.png' WHERE "imageUrl" = 'https://picsum.photos/seed/ca-phe-kem-trung/400/300';
UPDATE "Product" SET "imageUrl" = '/products/ca-phe-kem-muoi.png' WHERE "imageUrl" = 'https://picsum.photos/seed/ca-phe-kem-muoi/400/300';
UPDATE "Product" SET "imageUrl" = '/products/tra-sua-tran-chau.png' WHERE "imageUrl" = 'https://picsum.photos/seed/tra-sua-tran-chau/400/300';
UPDATE "Product" SET "imageUrl" = '/products/tra-sua-kem.png' WHERE "imageUrl" = 'https://picsum.photos/seed/tra-sua-kem/400/300';
