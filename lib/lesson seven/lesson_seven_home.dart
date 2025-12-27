import 'package:ca_222/lesson%20seven/home_controller.dart';
import 'package:ca_222/lesson%20seven/models/product_model.dart';
import 'package:ca_222/lesson%20seven/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LessonSevenHome extends StatelessWidget {
  LessonSevenHome({super.key});

  final controller = Get.put(HomeController());

  final productController = Get.put(ProductController());

  List<ProductModel> products = [
    ProductModel(id: "1", name: "product 1"),

    ProductModel(id: "2", name: "product 2"),

    ProductModel(id: "3", name: "product 3"),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lesson seven"),

        actions: [
          Obx(() {
            return IconButton(
              onPressed: () {},
              icon: Badge(
                label: Text("${productController.cartitems.length}"),
                child: Icon(Icons.shopping_bag),
              ),
            );
          }),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(products[index].name ?? ""),

                    trailing: IconButton(
                      onPressed: () {
                        productController.addToCart(products[index]);
                      },
                      icon: Obx(() {
                        bool isInCart = productController.isInCart(
                          products[index],
                        );
                        return isInCart
                            ? Icon(Icons.check)
                            : Icon(Icons.shopping_bag);
                      }),
                    ),
                  );
                },
              ),
            ),
            // Obx(() {
            //   return Text(
            //     "${controller.counter}",
            //     style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            //   );
            // }),

            // ElevatedButton(
            //   onPressed: () {
            //     controller.increment();
            //   },
            //   child: Text("Increment"),

            //   style: ElevatedButton.styleFrom(
            //     backgroundColor: Colors.brown,

            //     foregroundColor: Colors.white,
            //   ),
            // ),

            // ElevatedButton(
            //   onPressed: () {
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(
            //         builder: (context) {
            //           return SecondScreenLessonSeven();
            //         },
            //       ),
            //     );
            //   },
            //   child: Text("Go screen two"),

            //   style: ElevatedButton.styleFrom(
            //     backgroundColor: Colors.brown,

            //     foregroundColor: Colors.white,
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
