import 'package:ca_222/lesson%20seven/models/product_model.dart';
import 'package:get/state_manager.dart';

class ProductController extends GetxController {
  RxList cartitems = <ProductModel>[].obs;

  void addToCart(ProductModel product) {
    if (cartitems.any((element) => element.id == product.id)) {
      cartitems.removeWhere((element) => element.id == product.id);
    } else {
      cartitems.add(product);
    }
  }

  bool isInCart(ProductModel product) {
    return cartitems.any((element) => element.id == product.id);
  }
}
