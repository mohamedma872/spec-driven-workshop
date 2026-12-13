import '../l10n/app_strings.dart';
import '../shared/money.dart';

class CartItem {
  const CartItem({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.unitPrice,
    required this.quantity,
  });

  final String id;
  final String nameEn;
  final String nameAr;
  final Money unitPrice;
  final int quantity;

  Money get lineTotal => unitPrice * quantity;

  String name(AppStrings strings) => strings.isArabic ? nameAr : nameEn;
}

class Cart {
  const Cart(this.items);

  final List<CartItem> items;

  /// The sum of all lines. Prices include VAT.
  Money get subtotal => items.fold(Money.zero, (sum, item) => sum + item.lineTotal);

  /// The number of pieces, not the number of lines.
  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);
}

/// The cart the app opens with. Made-up products.
const demoCart = Cart([
  CartItem(
    id: 'earbuds',
    nameEn: 'Wireless earbuds',
    nameAr: 'سماعات لاسلكية',
    unitPrice: Money.sar(149),
    quantity: 1,
  ),
  CartItem(
    id: 'case',
    nameEn: 'Phone case',
    nameAr: 'غطاء هاتف',
    unitPrice: Money.sar(39, 50),
    quantity: 2,
  ),
  CartItem(
    id: 'cable',
    nameEn: 'USB-C cable',
    nameAr: 'كابل USB-C',
    unitPrice: Money.sar(25),
    quantity: 1,
  ),
]);
