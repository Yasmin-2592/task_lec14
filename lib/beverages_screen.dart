import 'package:flutter/material.dart';
import 'package:grocery_app/product_model.dart';
import 'package:grocery_app/widgets/product_item.dart';

class BeveragesScreen extends StatelessWidget {
  const BeveragesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Expanded(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Expanded(
                  child: Row(
                    children: [
                      Icon(Icons.arrow_back_ios_new, color: Color(0xff181725)),
                      SizedBox(width: 120),
                      Center(
                        child: Text(
                          "Beverages",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight(400),
                            color: Color(0xff181725),
                          ),
                        ),
                      ),
                      SizedBox(width: 90),
                      Icon(Icons.tune, color: Color(0xff181725)),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 30),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: .60,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemBuilder: (context, index) {
                      final item = beveragesProducts[index];
                      return ProductItem(
                        image: item.image,
                        text: item.title,
                        kilo: item.subTitle,
                        price: '\$' + item.price.toString(),
                      );
                    },

                    itemCount: 6,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
