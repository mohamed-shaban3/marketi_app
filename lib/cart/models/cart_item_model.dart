import 'package:marketi_nti/home/models/product_model.dart';

class CartItemModel {
  final ProductModel product;
  int quantity;

  CartItemModel({
    required this.product,
    this.quantity = 1, // الكمية الافتراضية عند الإضافة هي 1
  });
}