// Community Helper App - Shop Stock Helper
// Power Learn Project: Dart Lesson 1 and Lesson 2
//
// This program helps a small shop owner know what is available,
// what is running low, and what is out of stock.

class ShopProduct {
  // Fields describe each product.
  final String name;
  final String category;
  final double price;
  int quantity;
  final String? supplierPhone; // ? means this value may be null.

  // Constructor: used to create a ShopProduct object.
  ShopProduct({
    required this.name,
    required this.category,
    required this.price,
    required this.quantity,
    this.supplierPhone,
  });

  // Decide the stock status from the quantity.
  String get status {
    if (quantity == 0) {
      return 'OUT';
    } else if (quantity <= 3) {
      return 'LOW';
    } else {
      return 'OK';
    }
  }

  // Calculate the value of all units of this product.
  double get stockValue => price * quantity;
}

void main() {
  // A list stores all the product objects in one place.
  final List<ShopProduct> products = [
    ShopProduct(
      name: 'Anklet',
      category: 'Jewellery',
      price: 200,
      quantity: 10,
      supplierPhone: '0700 000 001',
    ),
    ShopProduct(
      name: 'Beaded belt',
      category: 'Clothing',
      price: 800,
      quantity: 2,
      supplierPhone: '0700 000 002',
    ),
    ShopProduct(
      name: 'Beaded bracelet',
      category: 'Jewellery',
      price: 150,
      quantity: 0,
      supplierPhone: '0700 000 003',
    ),
    ShopProduct(
      name: 'Beaded necklace',
      category: 'Jewellery',
      price: 500,
      quantity: 4,
      supplierPhone: '0700 000 004',
    ),
    ShopProduct(
      name: 'Decorative basket',
      category: 'Home',
      price: 1200,
      quantity: 1,
      supplierPhone: '0700 000 005',
    ),
    ShopProduct(
      name: 'Key holder',
      category: 'Home',
      price: 250,
      quantity: 8,
      supplierPhone: '0700 000 006',
    ),
    ShopProduct(
      name: 'Sandals',
      category: 'Clothing',
      price: 1000,
      quantity: 0,
      supplierPhone: null, // Example of missing information.
    ),
    ShopProduct(
      name: 'Small purse',
      category: 'Clothing',
      price: 600,
      quantity: 5,
      supplierPhone: '0700 000 008',
    ),
  ];

  printHeader(products.length);

  // Sort a copy of the list alphabetically by product name.
  final List<ShopProduct> sortedProducts = [...products]
    ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

  print('\nALL SHOP PRODUCTS (A TO Z)');
  print('-----------------------------------------------');
  for (int index = 0; index < sortedProducts.length; index++) {
    final product = sortedProducts[index];
    print(
      '${index + 1}. ${product.name} - ${formatMoney(product.price)}'
      ' - ${product.quantity} left - ${product.status}',
    );
  }

  // where() filters the list to show only products needing attention.
  final productsNeedingAttention = products
      .where((product) => product.status == 'LOW' || product.status == 'OUT')
      .toList();

  print('\nPRODUCTS THAT NEED ATTENTION');
  print('-----------------------------------------------');
  if (productsNeedingAttention.isEmpty) {
    print('All products have enough stock.');
  } else {
    for (final product in productsNeedingAttention) {
      print('${product.name} - ${product.status} (${product.quantity} left)');
    }
  }

  // Count products in each stock status.
  final int okCount = products.where((p) => p.status == 'OK').length;
  final int lowCount = products.where((p) => p.status == 'LOW').length;
  final int outCount = products.where((p) => p.status == 'OUT').length;

  print('\nSTOCK SUMMARY');
  print('-----------------------------------------------');
  print('OK: $okCount');
  print('LOW: $lowCount');
  print('OUT: $outCount');

  // map() gets the category names; toSet() removes duplicates.
  final categories = products.map((product) => product.category).toSet();

  // Count how many products belong to each category.
  print('\nPRODUCTS BY CATEGORY');
  print('-----------------------------------------------');
  for (final category in categories) {
    final count = products.where((p) => p.category == category).length;
    print('$category: $count');
  }

  // fold() adds the value of every product's stock.
  final double totalStockValue = products.fold(
    0.0,
    (total, product) => total + product.stockValue,
  );

  print('\nTOTAL VALUE OF STOCK');
  print('-----------------------------------------------');
  print(formatMoney(totalStockValue));

  // ?? supplies a safe message when a phone number is missing.
  print('\nSUPPLIER CONTACT CHECK');
  print('-----------------------------------------------');
  for (final product in products) {
    final phone = product.supplierPhone ?? 'Not available';
    print('${product.name}: $phone');
  }

  print('\nReport complete. Thank you for using the Community Helper App!');
}

// A function keeps the welcome message in one reusable place.
void printHeader(int numberOfProducts) {
  print('===============================================');
  print('       COMMUNITY HELPER APP');
  print('          SHOP STOCK HELPER');
  print('===============================================');
  print('Welcome! You have $numberOfProducts items in your list.');
}

// A function formats money clearly.
String formatMoney(double amount) {
  return 'KES ${amount.toStringAsFixed(0)}';
}
