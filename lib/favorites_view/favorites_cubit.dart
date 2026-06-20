import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketi_nti/home/models/product_model.dart';

class FavoritesCubit extends Cubit<List<ProductModel>> {
  FavoritesCubit() : super([]); 

  // دالة إضافة أو حذف المنتج (Toggle)
  void toggleFavorite(ProductModel product) {
    final currentFavorites = List<ProductModel>.from(state);
    
    // الفحص بالـ id للتأكد إذا كان المنتج موجوداً أم لا
    bool isExist = currentFavorites.any((element) => element.id == product.id);

    if (isExist) {
      // لو موجود احذفه
      currentFavorites.removeWhere((element) => element.id == product.id);
    } else {
      // لو مش موجود ضيفه
      currentFavorites.add(product);
    }
    
    emit(currentFavorites); // ابعت اللستة الجديدة للـ UI
  }

  // دالة مساعدة لفحص هل المنتج ده مفضل حالياً أم لا
  bool isFavorite(ProductModel product) {
    return state.any((element) => element.id == product.id);
  }
  void resetFavorites() {
  emit([]); // أو الحالة الابتدائية عندك اللي بتفضي اللستة
}
}