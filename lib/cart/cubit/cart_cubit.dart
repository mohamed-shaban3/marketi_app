import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketi_nti/home/models/product_model.dart';
import '../models/cart_item_model.dart'; // تأكد من مسار الموديل عندك

class CartCubit extends Cubit<List<CartItemModel>> {
  CartCubit() : super([]); // البداية قائمة فارغة لمنتجات السلة

  // 1. دالة إضافة منتج للسلة
  void addToCart(ProductModel product) {
    final currentCart = List<CartItemModel>.from(state);
    
    // الفحص لمعرفة هل المنتج مضاف مسبقاً؟ لو مضاف نزيد الكمية فقط
    int index = currentCart.indexWhere((item) => item.product.id == product.id);
    
    if (index != -1) {
      currentCart[index].quantity++;
    } else {
      currentCart.add(CartItemModel(product: product));
    }
    
    emit(currentCart); // تحديث السلة
  }

  // 2. دالة حذف منتج تماماً من السلة
  void removeFromCart(int productId) {
    final currentCart = List<CartItemModel>.from(state);
    currentCart.removeWhere((item) => item.product.id == productId);
    emit(currentCart);
  }

  // 3. زيادة الكمية (+)
  void incrementQuantity(int productId) {
    final currentCart = List<CartItemModel>.from(state);
    int index = currentCart.indexWhere((item) => item.product.id == productId);
    if (index != -1) {
      currentCart[index].quantity++;
      emit(currentCart);
    }
  }

  // 4. تقليل الكمية (-)
  void decrementQuantity(int productId) {
    final currentCart = List<CartItemModel>.from(state);
    int index = currentCart.indexWhere((item) => item.product.id == productId);
    if (index != -1 && currentCart[index].quantity > 1) {
      currentCart[index].quantity--;
      emit(currentCart);
    }
  }

  // 5. دالة حساب السعر الإجمالي لكل المنتجات في السلة
  double calculateTotalPrice() {
    double total = 0;
    for (var item in state) {
      double price = double.tryParse(item.product.price ?? '0') ?? 0;
      total += price * item.quantity;
    }
    return total;
  }
  void resetCart() {
  emit([]); // بتفضي قائمة المنتجات المضافة للسلة
}
}