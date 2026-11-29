const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

const products = [
  { name: 'Cà phê sữa', price: 35000, imageUrl: '/products/ca-phe-sua.png' },
  { name: 'Americano', price: 40000, imageUrl: '/products/americano.png' },
  { name: 'Cappuccino', price: 45000, imageUrl: '/products/cappuccino.png' },
  { name: 'Latte', price: 45000, imageUrl: '/products/latte.png' },
  { name: 'Bạc xỉu', price: 38000, imageUrl: '/products/bac-xiu.png' },
  { name: 'Trà đào', price: 39000, imageUrl: '/products/tra-dao.png' },
  { name: 'Trà vải', price: 39000, imageUrl: '/products/tra-vai.png' },
  { name: 'Matcha latte', price: 50000, imageUrl: '/products/matcha.png' },
  { name: 'Cà phê kem trứng', price: 60000, imageUrl: '/products/ca-phe-kem-trung.png' },
  { name: 'Cà phê kem muối' , price: 55000, imageUrl: '/products/ca-phe-kem-muoi.png' },
  { name: 'Trà sữa trân châu', price: 45000, imageUrl: '/products/tra-sua-tran-chau.png' },
  { name: 'Trà sữa kem', price: 50000, imageUrl: '/products/tra-sua-kem.png' },
];

async function main() {
  // Không ghi đè khi đã có dữ liệu (tránh xóa menu và lỗi khóa ngoại khi đã có
  // đơn hàng). Đặt SEED_RESET=true để xóa và nạp lại từ đầu.
  const existing = await prisma.product.count();
  if (existing > 0 && process.env.SEED_RESET !== 'true') {
    console.log(`Bỏ qua seed: đã có ${existing} sản phẩm`);
    return;
  }
  await prisma.product.deleteMany();
  await prisma.product.createMany({ data: products });
  console.log(`Seed xong: ${products.length} sản phẩm`);
}

main()
  .catch((e) => {
    console.error(e);
    process.exit(1);
  })
  .finally(() => prisma.$disconnect());